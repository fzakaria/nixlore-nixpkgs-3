From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stuck trying to add a binary cache
Date: Sat, 06 Jul 2019 17:57:14 +0000
Message-ID: <64359.c508943711@nixpkgs.nixlore.dev>
In-Reply-To: <64359@nixpkgs.nixlore.dev>
References: <64359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64359#issuecomment-508943711
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*Disclaimer* I haven't tried this with nixos-rebuild command on an ARM system, but the following is further down on the "NixOS on ARM" wiki...

Try the following options (both) `--option binary-caches http://nixos-arm.dezgeg.me/channel --option binary-cache-public-keys nixos-arm.dezgeg.me-1:xBaUKS3n17BZPKeyxL4JfbTqECsT+ysbDJz29kLFRW0=%`
