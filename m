From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice tests segfault on x86_64
Date: Mon, 30 May 2016 18:32:43 +0000
Message-ID: <15825.c222538651@nixpkgs.nixlore.dev>
In-Reply-To: <15825@nixpkgs.nixlore.dev>
References: <15825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15825#issuecomment-222538651
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious: Why was the channel updated if the test segfault? Shouldn't the update be postponed if a important test like this fails?
