From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Setting profile picture in gnome-control-center no longer works
Date: Thu, 16 Apr 2020 08:22:59 +0000
Message-ID: <85357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85357
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I can say is that on unstable, with Gnome 3.36.1, it does not seem to work.

```
Apr 15 23:29:12 laptop accounts-daemon[18839]: g_file_info_get_attribute_uint32: assertion 'G_IS_FILE_INFO (info)' failed
Apr 15 23:29:12 laptop accounts-daemon[18839]: g_file_info_get_file_type: assertion 'G_IS_FILE_INFO (info)' failed
Apr 15 23:29:12 laptop accounts-daemon[18839]: g_file_info_get_attribute_uint64: assertion 'G_IS_FILE_INFO (info)' failed
Apr 15 23:29:12 laptop .gnome-control-[23124]: SetIconFile call failed: GDBus.Error:org.freedesktop.Accounts.Error.Failed: file '/tmp/gnome-control-center-user-icon-K0IWI0' is not a regular file
```

I am certain this worked before, at least in 3.32, IIRC.

cc @austinbutler

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85357
