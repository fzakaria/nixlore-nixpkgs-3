From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlive: make updmap actually regenerate (#76826)
Date: Fri, 03 Jan 2020 15:46:34 +0000
Message-ID: <76867.c570610101@nixpkgs.nixlore.dev>
In-Reply-To: <76867@nixpkgs.nixlore.dev>
References: <76867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76867#issuecomment-570610101
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does "updmap --sys" include the operation of "updmap --sys −−syncwithtrees"? If not, this may break schemes smaller than scheme-full.
