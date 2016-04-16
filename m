From: "mbakke" <mbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow spaces in variables set through makeWrapperArgs
Date: Sat, 16 Apr 2016 09:41:39 +0000
Message-ID: <14753.c210782173@nixpkgs.nixlore.dev>
In-Reply-To: <14753@nixpkgs.nixlore.dev>
References: <14753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14753#issuecomment-210782173
X-GitHub-Login: mbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging sounds sensible. I assume Darwin is fine as bash arrays are used gratuitously elsewhere. It's easy enough to test, just add the above `makeWrapperArgs` example to any Python package with few dependencies (I've used `getmail` and `volatility` for testing) and check the resulting wrapper script.
