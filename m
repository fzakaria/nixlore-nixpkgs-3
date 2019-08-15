From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgresql plugins fixes
Date: Thu, 15 Aug 2019 13:53:50 +0000
Message-ID: <66657.c521649165@nixpkgs.nixlore.dev>
In-Reply-To: <66657@nixpkgs.nixlore.dev>
References: <66657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66657#issuecomment-521649165
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst Thanks for the notice. Seems tds_fdw does have some issues for pg >= 11: https://github.com/tds-fdw/tds_fdw/issues/181 and https://github.com/tds-fdw/tds_fdw/issues/205,

So marking it as broken for now is good for me. I'll investigate a fix and submit it in another PR.
