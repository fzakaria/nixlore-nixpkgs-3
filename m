From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QSql drivers missing
Date: Tue, 13 Aug 2019 16:50:14 +0000
Message-ID: <66547.c520915781@nixpkgs.nixlore.dev>
In-Reply-To: <66547@nixpkgs.nixlore.dev>
References: <66547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66547#issuecomment-520915781
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel I thought the `qsql` drivers could be added at runtime as plugins. I was hoping to do things this way to avoid having to recompile `qt` all the time. Adding `mssql` and `oracle` `qsql` drivers to nixpkgs isn't going to happen.
