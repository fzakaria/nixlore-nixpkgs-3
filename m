From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QGtkStyle and unstyled Qt 5 applications
Date: Thu, 02 Jun 2016 13:21:56 +0000
Message-ID: <15926.c223289396@nixpkgs.nixlore.dev>
In-Reply-To: <15926@nixpkgs.nixlore.dev>
References: <15926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15926#issuecomment-223289396
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel Also, do I understand correctly that now when we split GTK style plugin into another output we can drop `gtkStyle` flag (I'm not even sure it would work disabled because moving the plugin to another output is unconditional)? If it's okay I'll prepare a patch.
