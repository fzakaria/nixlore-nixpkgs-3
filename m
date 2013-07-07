From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add slic3r, tool used in 3d printing
Date: Sun, 07 Jul 2013 22:59:15 +0000
Message-ID: <614.c20579308@nixpkgs.nixlore.dev>
In-Reply-To: <614@nixpkgs.nixlore.dev>
References: <614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/614#issuecomment-20579308
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, it's exactly the same errors with perl 5.14 (except no "Perl >= 5.16 is not supported" warnings :-)).

For reference, here are some upstream issue URLs related to to decimal/comma issue:

https://github.com/alexrj/Slic3r/issues/538
https://github.com/alexrj/Slic3r/pull/936

Searching for issues related to the new errors returns ~3 reports from about a year ago. All of them have been closed. I've opened up a new one:

https://github.com/alexrj/Slic3r/issues/1303
