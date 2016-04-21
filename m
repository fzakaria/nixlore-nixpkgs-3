From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: use a better relaxng validation tool #4966
Date: Thu, 21 Apr 2016 15:57:22 +0000
Message-ID: <14320.c212985876@nixpkgs.nixlore.dev>
In-Reply-To: <14320@nixpkgs.nixlore.dev>
References: <14320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14320#issuecomment-212985876
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick idea: maybe add a flag so that those who want to get better error messages can do e.g. `nix-build -A manualDebug release.nix`?
