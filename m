From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go: built-in cross compile not working for non-simple cases
Date: Thu, 03 Jan 2019 00:41:05 +0000
Message-ID: <52260.c451029010@nixpkgs.nixlore.dev>
In-Reply-To: <52260@nixpkgs.nixlore.dev>
References: <52260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52260#issuecomment-451029010
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that makes sense. I think it might be detecting that GOROOT is read only and not downloading anything more? This is definitely something we should figure out how to support.
