From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Tue, 16 Jul 2013 00:09:19 +0000
Message-ID: <649.c21013094@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-21013094
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears to be a PAM thing. The solution is apparently to delete the line "session required pam_loginuid.so" from /etc/pam.d/login. Or whatever that means for NixOS :-)

https://ask.fedoraproject.org/question/25453/weston-launch-start-problem/
