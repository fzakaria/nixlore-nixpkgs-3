From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mendeley: problems with read-only gconf path
Date: Wed, 12 Apr 2017 07:55:04 +0000
Message-ID: <24821.c293502109@nixpkgs.nixlore.dev>
In-Reply-To: <24821@nixpkgs.nixlore.dev>
References: <24821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24821#issuecomment-293502109
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lummax `gconftool-2` is in my PATH.

```
$ gconftool-2 
Run 'gconftool-2 --help' to see a full list of available command line options.
steveej@steveej-laptop ✗ ~
$ mendeleydesktop 
Error setting value: Can't overwrite existing read-only value: Can't overwrite existing read-only value: Value for `/desktop/gnome/url-handlers/mendeley/command' set in a read-only source at the front of your configuration path
Error setting value: Can't overwrite existing read-only value: Can't overwrite existing read-only value: Value for `/desktop/gnome/url-handlers/mendeley/enabled' set in a read-only source at the front of your configuration path
```
