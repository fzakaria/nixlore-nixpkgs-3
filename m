From: "xurei" <xurei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Just updated, display-manager crashes on boot
Date: Wed, 16 Jan 2019 19:36:58 +0000
Message-ID: <54088.c454911056@nixpkgs.nixlore.dev>
In-Reply-To: <54088@nixpkgs.nixlore.dev>
References: <54088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54088#issuecomment-454911056
X-GitHub-Login: xurei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After experimentation, it seems that GDM is causing the problem. I can login with lightdm but I lose the windows decorator.
