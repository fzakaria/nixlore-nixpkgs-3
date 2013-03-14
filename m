From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wicd failure
Date: Thu, 14 Mar 2013 23:19:57 +0000
Message-ID: <379.c14935416@nixpkgs.nixlore.dev>
In-Reply-To: <379@nixpkgs.nixlore.dev>
References: <379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379#issuecomment-14935416
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating to 1.7.2.4 but it doesn't help. The error message now reads:

```
ERROR:dbus.connection:Exception in handler for D-Bus signal:
Traceback (most recent call last):
  File "/nix/store/zk8666hkj4gr8vqr851bw3xdbs6bsjvm-dbus-python-0.84.0/lib/python2.7/site-packages/dbus/connection.py", line 214, in maybe_handle_message
    self._handler(*args, **kwargs)
  File "/nix/store/n62lbjjxs6lnpbcb072wbwqnqni29c3j-wicd-1.7.2.4/share/gtk/gui.py", line 253, in handle_connection_results
    error(self.window, language[results], block=False)
KeyError: dbus.String(u'failed')
```
