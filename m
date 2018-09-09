From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Sun, 09 Sep 2018 06:27:19 +0000
Message-ID: <18530.c419694099@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-419694099
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there some way to enable `separateDebugInfo` based on the presence of a c/cpp/... compiler in the build inputs ? That would force to use `stdenvNoCC` when there is no need to. And would also help catching rogue overrides of `buildCommand`.
