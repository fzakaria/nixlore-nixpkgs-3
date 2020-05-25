From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (i2pd.nix) value is a function while a Boolean was expected [20.03]
Date: Mon, 25 May 2020 17:32:53 +0000
Message-ID: <86540.c633662594@nixpkgs.nixlore.dev>
In-Reply-To: <86540@nixpkgs.nixlore.dev>
References: <86540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86540#issuecomment-633662594
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just examining: this was broken by 1d61efb7f177f7b70c467ab4940fde0a3481d4dc and fixed by 9bab9e2ec6be97489ab712b69f7fbb3ece4739d7 in master.
