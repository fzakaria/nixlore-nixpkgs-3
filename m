From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncplay: 1.6.4 -> 1.6.4a, and upgrade dependency from Qt4 to Qt5
Date: Thu, 19 Dec 2019 18:33:44 +0000
Message-ID: <63882.c567609087@nixpkgs.nixlore.dev>
In-Reply-To: <63882@nixpkgs.nixlore.dev>
References: <63882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63882#issuecomment-567609087
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually had the same problem, until I updated my system. I believe it's a known problem for Qt apps in general due to a mismatch between the Qt libraries you have installed in the root system vs. the ones used in an app built against nixpkgs master, but I didn't investigate deeply since updating fixed it.
