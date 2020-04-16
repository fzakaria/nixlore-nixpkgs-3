From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Thu, 16 Apr 2020 06:38:39 +0000
Message-ID: <10025.c614445296@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-614445296
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not clear to me whether I currently _should_ be able to set a custom profile picture through Gnome's built-in settings or not. What I can say is that on unstable, with Gnome 3.36.1, it does not work for me.

```
Apr 15 23:29:12 laptop accounts-daemon[18839]: g_file_info_get_attribute_uint32: assertion 'G_IS_FILE_INFO (info)' failed
Apr 15 23:29:12 laptop accounts-daemon[18839]: g_file_info_get_file_type: assertion 'G_IS_FILE_INFO (info)' failed
Apr 15 23:29:12 laptop accounts-daemon[18839]: g_file_info_get_attribute_uint64: assertion 'G_IS_FILE_INFO (info)' failed
Apr 15 23:29:12 laptop .gnome-control-[23124]: SetIconFile call failed: GDBus.Error:org.freedesktop.Accounts.Error.Failed: file '/tmp/gnome-control-center-user-icon-K0IWI0' is not a regular file
```
