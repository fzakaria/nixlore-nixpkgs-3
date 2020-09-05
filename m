From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 75: go-1.12.9: 1 advisory
Date: Sat, 05 Sep 2020 10:55:53 +0000
Message-ID: <68565.c687590250@nixpkgs.nixlore.dev>
In-Reply-To: <68565@nixpkgs.nixlore.dev>
References: <68565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68565#issuecomment-687590250
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- CVE-2018-17075: Fixed upstream at [aaf6012](https://github.com/golang/net/commit/aaf60122140d3fcf75376d319f0554393160eb50).
  Note: [golang.org/x/net](https://pkg.go.dev/golang.org/x/net) is not in the standard library. See also: https://github.com/NixOS/nixpkgs/issues/61955#issuecomment-686192969
