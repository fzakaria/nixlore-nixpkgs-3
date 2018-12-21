From: "nyanloutre" <nyanloutre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.pyqt5: 5.10.1 -> 5.11.3
Date: Fri, 21 Dec 2018 09:01:44 +0000
Message-ID: <49400.c449319915@nixpkgs.nixlore.dev>
In-Reply-To: <49400@nixpkgs.nixlore.dev>
References: <49400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49400#issuecomment-449319915
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl thanks for the suggestion, I will try to simlink the sip library in the right pyqt5 directory

EDIT: it's working with a simlink (and the sip package can be left as it is)
