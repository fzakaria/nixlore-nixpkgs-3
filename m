From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 2.7 Full: sqlite3 module doesn't work in virtualenv
Date: Wed, 12 Jun 2013 14:49:56 +0000
Message-ID: <492.c19330792@nixpkgs.nixlore.dev>
In-Reply-To: <492@nixpkgs.nixlore.dev>
References: <492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/492#issuecomment-19330792
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I see your point. I don't understand, though, how use of plain
python instead of python-wrapper alleviates that particular issue in any
way? If python is re-built, then a virtual environment generated with
the old version has a dangling reference, too, doesn't it?
