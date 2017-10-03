From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasmashell crashing on NixOS 17.09
Date: Tue, 03 Oct 2017 20:47:30 +0000
Message-ID: <30011.c333973396@nixpkgs.nixlore.dev>
In-Reply-To: <30011@nixpkgs.nixlore.dev>
References: <30011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30011#issuecomment-333973396
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, this error is manifesting as `KActivities` crashing.

```
Setting the name of  0x1773bf0  to  "org.kde.ActivityManager.ActivityTemplates"
Setting the name of  0x1780b50  to  "org.kde.ActivityManager.RunApplication"
Setting the name of  0x1781630  to  "org.kde.ActivityManager.Resources.Scoring"
Creating directory:  "/home/pjones/.local/share/kactivitymanagerd/resources/"
Cannot mix incompatible Qt library (version 0x50900) with this library (version 0x50901)
"Message recipient disconnected from message bus without replying"
Service started, version: 
Cleaning up...
Service started, version: 
Cleaning up...
KActivities: FATAL ERROR: Failed to contact the activity manager daemon
```
