From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to import xapian bindings in python.
Date: Tue, 31 Mar 2015 20:57:22 +0000
Message-ID: <7105.c88242440@nixpkgs.nixlore.dev>
In-Reply-To: <7105@nixpkgs.nixlore.dev>
References: <7105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7105#issuecomment-88242440
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still feel we should be able to have python pick up modules from system/default/user profiles. We just have to make sure that e.g. python2.7 only sees the 2.7 modules and so on. It doesn't have to use PYTHONPATH to do that.
