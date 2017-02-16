From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: init at 20170209.17b641d
Date: Thu, 16 Feb 2017 10:15:34 +0000
Message-ID: <22777.c280290261@nixpkgs.nixlore.dev>
In-Reply-To: <22777@nixpkgs.nixlore.dev>
References: <22777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22777#issuecomment-280290261
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about making a service which runs the keybase service and mounts kbfs? Can we make the gui depend on having the service running?
