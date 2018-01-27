From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop failed to run
Date: Sat, 27 Jan 2018 15:56:48 +0000
Message-ID: <33729.c360993942@nixpkgs.nixlore.dev>
In-Reply-To: <33729@nixpkgs.nixlore.dev>
References: <33729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33729#issuecomment-360993942
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegle Could it be possible that nixos-unstable was at 95880aaf062 (unfortunately nixos-unstable is often a bit behind master)? Currently nixos-unstable is based on 95880aaf062 which contains the fix (a03b2b99af92a97198c903436823d3135a5f6e49). Could you try updating your channel and running `nix-shell -p tdesktop --pure` again?
