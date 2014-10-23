From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xfce mixer applet does not work
Date: Thu, 23 Oct 2014 10:31:31 +0000
Message-ID: <4563.c60220038@nixpkgs.nixlore.dev>
In-Reply-To: <4563@nixpkgs.nixlore.dev>
References: <4563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4563#issuecomment-60220038
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, xfce4-mixer works fine, and it is what is run by the applet as well. I tried setting `$GST_PLUGIN_SYSTEM_PATH` for xfce4-panel, but that did not solve the problem for me. Any idea by which mechanism the applet uses gstreamer?
