From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-sam-cli: 0.14.2 -> 0.16.1
Date: Sat, 25 May 2019 01:44:09 +0000
Message-ID: <62011.c495825211@nixpkgs.nixlore.dev>
In-Reply-To: <62011@nixpkgs.nixlore.dev>
References: <62011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62011#issuecomment-495825211
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing this, @Ma27!

I forgot to rebuild the `aws-sam-cli` after rebase, and `aws-sam-translator` was also updated.

I've updated `aws-sam-cli` to pin `aws-sam-translator` at 0.10.0
