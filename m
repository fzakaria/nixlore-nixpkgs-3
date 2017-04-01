From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Build all kernel modules for ARM and Aarch64
Date: Sat, 01 Apr 2017 12:13:18 +0000
Message-ID: <24229.c290916455@nixpkgs.nixlore.dev>
In-Reply-To: <24229@nixpkgs.nixlore.dev>
References: <24229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24229#issuecomment-290916455
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding @edolstra's comment, maybe scoping the name a bit would make it clearer that it only affects the automodules option/logic. E.g. name it `kernelAutoModulesPreferBuiltin` or maybe `kernelAutoModules` could be turned into tristate option of `true`, `false`, `"preferBuiltin"`. I don't have strong opinions though.
