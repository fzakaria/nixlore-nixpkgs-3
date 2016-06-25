From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoupgrade not run when the machine doesn't run all the time
Date: Sat, 25 Jun 2016 07:16:24 +0000
Message-ID: <15689.c228518584@nixpkgs.nixlore.dev>
In-Reply-To: <15689@nixpkgs.nixlore.dev>
References: <15689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15689#issuecomment-228518584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc: I think systemd has an option to start a service as soon as possible if it missed the previous timer event due to the machine being powered off.
