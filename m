From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc crashes with qgnomeplatform enabled
Date: Sat, 04 Jul 2020 01:45:33 +0000
Message-ID: <87667.c653706753@nixpkgs.nixlore.dev>
In-Reply-To: <87667@nixpkgs.nixlore.dev>
References: <87667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87667#issuecomment-653706753
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For #75851, adding the wrappers did work to solve the issue opening files from the file menu. But this was a while ago. I haven't tried it recently on 20.03.

While polluting everything with gtk is not great, vlc is currently "buggy" from an end user perspective. Could we do a temporary fix while working on a more ideal solution?
