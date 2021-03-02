From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-init: run userdata as a script if it starts with #!
Date: Tue, 02 Mar 2021 07:53:53 +0000
Message-ID: <67345.c788698790@nixpkgs.nixlore.dev>
In-Reply-To: <67345@nixpkgs.nixlore.dev>
References: <67345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67345#issuecomment-788698790
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proposed changes all look sensible to me. I took the implementation from elsewhere in nixpkgs (currently in [stdenv](https://github.com/thefloweringash/nixpkgs/blob/3f7b5310cdf2128e2c7578e06a29a337c5c3a149/pkgs/stdenv/generic/setup.sh#L195-L205)) without checking the details. I've committed the suggested changes here through github.
