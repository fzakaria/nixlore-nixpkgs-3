From: "tasmo" <tasmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-desktop crashes when attempting to attach a file on KDE system
Date: Tue, 07 Apr 2020 16:14:30 +0000
Message-ID: <83544.c610480995@nixpkgs.nixlore.dev>
In-Reply-To: <83544@nixpkgs.nixlore.dev>
References: <83544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83544#issuecomment-610480995
X-GitHub-Login: tasmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now riot-desktop crashes here with the following error:

```
(electron:25597): GLib-GIO-ERROR **: 18:09:09.944: Settings schema 'org.gtk.Settings.FileChooser' is not installed
[1]    25597 trace trap (core dumped)  riot-desktop
```
