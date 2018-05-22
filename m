From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] db dependees: fix regression from introducing multiple outputs
Date: Tue, 22 May 2018 13:04:17 +0000
Message-ID: <40906.c390981997@nixpkgs.nixlore.dev>
In-Reply-To: <40906@nixpkgs.nixlore.dev>
References: <40906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40906#issuecomment-390981997
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`outputs = [ "bin" "out" "dev" ];` seems to compile for me, I guess I'll switch to that.
