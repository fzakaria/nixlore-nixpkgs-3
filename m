From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stack on 17.09 #c882c4d fails on `stack new` complaining about AesonException
Date: Wed, 21 Feb 2018 07:19:02 +0000
Message-ID: <35260.c367234902@nixpkgs.nixlore.dev>
In-Reply-To: <35260@nixpkgs.nixlore.dev>
References: <35260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35260#issuecomment-367234902
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Funny, I hit this yesterday.) I worked around it by specifying --resolver=lts-9.14.
