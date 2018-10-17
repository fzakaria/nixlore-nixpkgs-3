From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 4.1.2 -> 5.1.0
Date: Wed, 17 Oct 2018 17:07:35 +0000
Message-ID: <45834.c430710341@nixpkgs.nixlore.dev>
In-Reply-To: <45834@nixpkgs.nixlore.dev>
References: <45834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45834#issuecomment-430710341
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar, I see. As far as I can tell, it should just need the removal of `glog`, right?

I've made this change and it's building happily. However, I am seeing a failure in use: https://github.com/MisterTea/EternalTerminal/issues/106#issuecomment-430706215 

I'll update here when I figure out what the deal is.
