From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce mixer applet does not work
Date: Thu, 23 Oct 2014 11:27:14 +0000
Message-ID: <4563.c60225029@nixpkgs.nixlore.dev>
In-Reply-To: <4563@nixpkgs.nixlore.dev>
References: <4563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4563#issuecomment-60225029
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean `xfce4-panel`? It loads plugin which is provided by `xfce4-mixer`, and which has this dependency.
