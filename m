From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.43.0 -> 1.44.6, fixes CVE-2019-1010238
Date: Mon, 21 Oct 2019 22:18:20 +0000
Message-ID: <71571.c544731891@nixpkgs.nixlore.dev>
In-Reply-To: <71571@nixpkgs.nixlore.dev>
References: <71571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71571#issuecomment-544731891
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From IRC:

|  sender  |                                                                    message                                                                    |
|----------|-----------------------------------------------------------------------------------------------------------------------------------------------|
| alatiera | mclasen: you did a 1.44.6-2 tag but didn't upload a tarball                                                                                   |
| bochecha | yeah, with a signle commit adding back PangoFontsetSimple                                                                                     |
| mclasen  | alatiera: I believe that is *the* 1.44.6 tag                                                                                                  |
|          | and there is a 1.44.6 tarball on d.g.o                                                                                                        |
| alatiera | mclasen: the tarball is from first tag, we double checked it over the weekend                                                                 |
| mclasen  | alright, I'll try to get some pango time this week                                                                                            |
| alatiera | we could also include this one patch in the flatpak sdk till a .7 tag is around, from the issue it seems that the api is used by pygtk mostly |

https://gitlab.gnome.org/GNOME/pango/compare/1.44.6...1.44.6-2

That should work for us. Could you try adding https://gitlab.gnome.org/GNOME/pango/commit/8a408d4f25ddb0e3d6020cdde0cd8f8a19ee8db2.patch to patches?
