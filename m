From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rngd: update modalias to match cpu type
Date: Sat, 17 Sep 2016 00:31:21 +0000
Message-ID: <18680.c247737458@nixpkgs.nixlore.dev>
In-Reply-To: <18680@nixpkgs.nixlore.dev>
References: <18680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18680#issuecomment-247737458
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, the `bindsTo` line should pull it in if there's a hardware random device, and if there's not what is rngd doing at all?
