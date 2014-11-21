From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add Bosun, scollector, OpenTSDB and HBase
Date: Fri, 21 Nov 2014 14:34:55 +0000
Message-ID: <5064.c63977481@nixpkgs.nixlore.dev>
In-Reply-To: <5064@nixpkgs.nixlore.dev>
References: <5064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5064#issuecomment-63977481
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What "machinery"? The whole thing packages an application - [bosun](http://bosun.org). `hbase`, `opentsdb` are dependencies, and `scollector` is a sibling package that puts data into `bosun`. I'll add meta tags now.
