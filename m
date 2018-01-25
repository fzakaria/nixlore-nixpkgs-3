From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gthumb: 3.5.3 -> 3.6.0
Date: Thu, 25 Jan 2018 14:15:16 +0000
Message-ID: <34254.c360478346@nixpkgs.nixlore.dev>
In-Reply-To: <34254@nixpkgs.nixlore.dev>
References: <34254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34254#issuecomment-360478346
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wanted to test this out, but both the old and the new version seem to not work for me, going to a folder with pictures in it shows it as empty. I am getting the following seemingly related errors when starting it:

```
(gthumb:8477): GLib-GIO-CRITICAL **: g_file_new_for_path: assertion 'path != NULL' failed
(gthumb:8477): GLib-GIO-CRITICAL **: g_file_get_uri: assertion 'G_IS_FILE (file)' failed
(gthumb:8477): GLib-GObject-CRITICAL **: g_object_unref: assertion 'G_IS_OBJECT (object)'
 failed
```
