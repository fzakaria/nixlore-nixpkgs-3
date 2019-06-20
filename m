From: "royneary" <royneary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nim: 0.19.4 -> 0.20.0
Date: Thu, 20 Jun 2019 19:50:47 +0000
Message-ID: <62845.c504159222@nixpkgs.nixlore.dev>
In-Reply-To: <62845@nixpkgs.nixlore.dev>
References: <62845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62845#issuecomment-504159222
X-GitHub-Login: royneary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl fixed. It was because in master someone removed a variable that was then unused but is now used again :-)
