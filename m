From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ntopng: 2.0 -> 3.8
Date: Wed, 06 Nov 2019 20:29:24 +0000
Message-ID: <72862.c550486999@nixpkgs.nixlore.dev>
In-Reply-To: <72862@nixpkgs.nixlore.dev>
References: <72862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72862#issuecomment-550486999
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one more thing that needs to change is that the new daemon requires one to change the password. The default user/password is accepted, but you have to give a new one. Which does not work currently, since it probably cannot store the password anywhere...
