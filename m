From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: dont include cudatoolkit unless cudaSupport is used
Date: Thu, 19 Oct 2017 13:35:25 +0000
Message-ID: <30548.c337909589@nixpkgs.nixlore.dev>
In-Reply-To: <30548@nixpkgs.nixlore.dev>
References: <30548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30548#issuecomment-337909589
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it's because of https://github.com/NixOS/nixpkgs/issues/7541 and me having `cudaSupport = true;` in `config.nix`.
