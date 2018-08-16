From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add missing licenses
Date: Thu, 16 Aug 2018 21:33:05 +0000
Message-ID: <43716.c413691489@nixpkgs.nixlore.dev>
In-Reply-To: <43716@nixpkgs.nixlore.dev>
References: <43716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43716#issuecomment-413691489
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I learned while browsing through the list, trying to figure out licenses:

There are a lot of false positives on the list (aliases). Fortunately, the unique list will be a bit shorter. 

Homepages seize to exist (see https://github.com/NixOS/nixpkgs/issues/45076), specially when projects are abandoned.

A lot of packages can not be categorized by a single license. For example, some parts of the code are GPL while others are BSD. A specially bad example is libressl (https://en.wikipedia.org/wiki/LibreSSL),
which contains at least 4 different licenses.
Is it possible to provide a list of licenses instead of a single value? What would be best way to handle such types of source code?
