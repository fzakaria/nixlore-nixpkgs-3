From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.5 -> 2.6.2
Date: Wed, 05 Jun 2019 16:50:06 +0000
Message-ID: <62695.c499165592@nixpkgs.nixlore.dev>
In-Reply-To: <62695@nixpkgs.nixlore.dev>
References: <62695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62695#issuecomment-499165592
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and you need to add `openssl` to the buildInputs for `caf`.
