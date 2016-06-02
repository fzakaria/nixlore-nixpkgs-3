From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Thu, 02 Jun 2016 13:10:44 +0000
Message-ID: <15926.c223286417@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-223286417
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well, at least it's indeed their decision. And, uh-oh, adding the plugin into environment actually _fixes_ calls from `libQtWidgets`. I'm not sure I can imagine how that works on their side.

Thank you for your help! I think this deserves a small notice in the manual -- I'll look at adding it later.
