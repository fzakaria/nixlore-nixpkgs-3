From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't create LVM snapthot
Date: Mon, 17 Aug 2015 12:16:09 +0000
Message-ID: <9246.c131797452@nixpkgs.nixlore.dev>
In-Reply-To: <9246@nixpkgs.nixlore.dev>
References: <9246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9246#issuecomment-131797452
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I tried to load this module, but it seems to be buggy.
This is my dmesg output:

```
[4113648.928318] dm_snapshot: Unknown symbol dm_bufio_prefetch (err 0)
[4113648.928343] dm_snapshot: Unknown symbol dm_bufio_read (err 0)
[4113648.928381] dm_snapshot: Unknown symbol dm_bufio_client_destroy (err 0)
[4113648.928405] dm_snapshot: Unknown symbol dm_bufio_client_create (err 0)
[4113648.928412] dm_snapshot: Unknown symbol dm_bufio_release (err 0)
[4113648.928477] dm_snapshot: Unknown symbol dm_bufio_set_minimum_buffers (err 0)
[4113648.928484] dm_snapshot: Unknown symbol dm_bufio_get_device_size (err 0)
[4113648.928506] dm_snapshot: Unknown symbol dm_bufio_forget (err 0)
```
