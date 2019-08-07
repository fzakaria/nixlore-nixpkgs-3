From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make hostname in tests overridable
Date: Wed, 07 Aug 2019 10:01:58 +0000
Message-ID: <66257.c519030646@nixpkgs.nixlore.dev>
In-Reply-To: <66257@nixpkgs.nixlore.dev>
References: <66257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66257#issuecomment-519030646
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately `mysqlReplication` fails because of an unrelated error (it also fails on `master`). Trying another test:

@GrahamcOfBorg test proxy
