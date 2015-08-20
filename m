From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Thu, 20 Aug 2015 14:11:02 +0000
Message-ID: <9343.c133024079@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-133024079
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akaWolf: I have no idea :-) I just debugged the failing withDocumentation=true build and found it was due to "qmake -query" returning something different from reality (regarding the docdir).
