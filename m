From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ES_JVM_OPTIONS is ignored with Elasticsearch 6
Date: Thu, 15 Mar 2018 19:17:45 +0000
Message-ID: <37102.c373492529@nixpkgs.nixlore.dev>
In-Reply-To: <37102@nixpkgs.nixlore.dev>
References: <37102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37102#issuecomment-373492529
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> did you intend that for ES 6, both es5 = true and es6 = true?

Yes I think I did. The variables could better be named something like `esGE5` and `esGE6` as in Greater or Equal to.
