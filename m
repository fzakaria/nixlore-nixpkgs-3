From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fdkaac: init at 1.0.0
Date: Mon, 18 May 2020 10:29:34 +0000
Message-ID: <87952.r413467435@nixpkgs.nixlore.dev>
In-Reply-To: <87952@nixpkgs.nixlore.dev>
References: <87952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87952#pullrequestreview-413467435
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It seems to build and run fine for me, but as @lunik1 mentioned the name could be misleading.

I think the code as is is fine, but might be worth renaming the attribute to append `-cli` at the end of it to make the difference more clear.

Reviewed-by: etu <etu@users.noreply.github.com>
