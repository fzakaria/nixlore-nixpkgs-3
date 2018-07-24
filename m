From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: init at 0.3.2
Date: Tue, 24 Jul 2018 16:31:42 +0000
Message-ID: <44033.c407469680@nixpkgs.nixlore.dev>
In-Reply-To: <44033@nixpkgs.nixlore.dev>
References: <44033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44033#issuecomment-407469680
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit It probably doesn't, it's much more likely someone broke eval on master. Maybe @peti in https://github.com/NixOS/nixpkgs/commit/2c72d70970baa52d28ab1ce2282d5669b40aa36f

Edit: Fixed it in https://github.com/NixOS/nixpkgs/commit/bc52706a044a229960d9d37deb6b1fdde688d777 and https://github.com/NixOS/nixpkgs/commit/e7be6e0d00ad6e25350ba70c2c8138d43482aab7
