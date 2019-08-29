From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Thu, 29 Aug 2019 02:11:43 +0000
Message-ID: <67636.c525991870@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-525991870
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Which is to say, you could try evaluating the configuration locally.

Alternatively, you could try generating some sort of state file, which you read in your overlay.

(I'm only half joking; nixos needs the windows registry? :P)
