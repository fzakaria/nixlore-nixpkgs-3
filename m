From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jenkins: 1.3.0 -> 1.4.0
Date: Thu, 07 Feb 2019 23:19:09 +0000
Message-ID: <55340.c461632207@nixpkgs.nixlore.dev>
In-Reply-To: <55340@nixpkgs.nixlore.dev>
References: <55340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55340#issuecomment-461632207
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed that you didn't pull in all the deps `test-requirements.txt` which I suppose is fine.

Though I did see some warnings when the tests were running
```
WARNING:root:JENKINS_API_EXTRA_HEADERS adds these HTTP headers: ['X-Auth: 123', 'X-Key: 234']
.WARNING:root:JENKINS_API_EXTRA_HEADERS adds these HTTP headers: ['X-Auth: 123', 'X-Key: 234']
.....................building False
msg test
revision 66
user unknown
building False
msg test
revision 66
user unknown
building False
msg test
revision 66
user unknown
building False
msg test
revision 66
user unknown
```
