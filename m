From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update systemd and unbreak staging
Date: Fri, 23 Mar 2018 09:15:52 +0000
Message-ID: <37647.c375589598@nixpkgs.nixlore.dev>
In-Reply-To: <37647@nixpkgs.nixlore.dev>
References: <37647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37647#issuecomment-375589598
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz https://github.com/systemd/systemd/pull/8258/commits/73fc96c8ac0aa95477e53838a22ce94918c9d06f#r176675065 found the offending change (notice that it was done in _logging improvements_ \~_~). It seems from the code the previous naming has been a bug! We can wait for upstream comments I guess.
