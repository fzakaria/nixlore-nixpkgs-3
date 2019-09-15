From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Icons doens't showed in Eolie
Date: Sun, 15 Sep 2019 20:32:44 +0000
Message-ID: <68851.c531596961@nixpkgs.nixlore.dev>
In-Reply-To: <68851@nixpkgs.nixlore.dev>
References: <68851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68851#issuecomment-531596961
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried with Xterm and QtTerm, and i don't have icons issue

---

I don't know if it's a bug with Eolie that is solved with new version, i just tried this browser for the first time today

It could be a good idea to upgrade it (i don't know how to do it)

---

For the parameters issue, i can see this in the console output when i start Eolie

Something related to `memory` with the message

> Your settings will not be saved or shared with other applications.

```
GLib-GIO-Message: 22:25:48.261: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
Could not initialize PyGObjectGLib-GIO-Message: 22:25:48.980: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

An error
```
[ERROR] 2019-09-15 22:25:49 DatabasePhishing::__save_rules():Expecting value: line 1 column 1 (char 0) -> b'You have exceeded the request rate limit for this method. Please see the response headers for usage stats. For more information about rate limiting on Phishtank, please see our developer site: http://www.phishtank.com/developer_info.php'
```

When i quit Eolie, i have this error
```
[ERROR] 2019-09-15 22:27:33 Application::__on_forms_filled(): g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.NameHasNoOwner: Name "org.gnome.Eolie.Proxy.Page1" does not exist (3)
```
