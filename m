From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FeedReader 2.0
Date: Fri, 02 Jun 2017 16:21:04 +0000
Message-ID: <26090.c305836949@nixpkgs.nixlore.dev>
In-Reply-To: <26090@nixpkgs.nixlore.dev>
References: <26090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26090#issuecomment-305836949
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great, I'm really excited about getting FeedReader to NixOS. However, I tried this PR but I get the following error:
```
[ DEBUG ] write login data
[ DEBUG ] OwnCloud URL: https://somedomain.com/index.php/apps/news/api/v1-2/

(feedreader:11338): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

(feedreader:11338): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files
** Message: Remote error from secret service: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.secrets was not provided by any .service files
[ ERROR ] OwncloudNewsUtils: setPassword: The name org.freedesktop.secrets was not provided by any .service files
[ DEBUG ] LoginPage: status = FEED_READER_LOGIN_RESPONSE_ALL_EMPTY
[ DEBUG ] MainWindow: show error bar - errorCode = 5
[ DEBUG ] MainWindow: show error bar
[ DEBUG ] DBusConnection: setOffline
```
I can't add ownCloud account, it just prints this into terminal and tells me to give login details in the GUI although I've given them. I'm using KDE if that matters. Do I need to do something or any ideas what could be wrong here?
