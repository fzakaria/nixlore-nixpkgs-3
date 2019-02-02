From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Wrap Qt applications
Date: Sat, 02 Feb 2019 22:57:22 +0000
Message-ID: <54525.c460006683@nixpkgs.nixlore.dev>
In-Reply-To: <54525@nixpkgs.nixlore.dev>
References: <54525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54525#issuecomment-460006683
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst This **alone** would not help the situation with binary distributions, but it would help not to put everything into `propagatedUserEnvPkgs` and this would let us do **that**.
