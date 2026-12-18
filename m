From: "novmar" <novmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/jitsi-meet: Prosody loads modules removed from jitsi-meet-prosody (speakerstats, av_moderation, room_metadata, conference_duration_component) and pubsub fails on Prosody 13
Date: Fri, 18 Dec 2026 20:19:39 +0000
Message-ID: <604382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604382
X-GitHub-Login: novmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218201939.pQhCfrxOyOJ52ZRAVaiY3hw7JvQTE3ubUnw-WWmj_EM@z>

```
modulemanager: Error initializing module 'pubsub' on 'meet.example.org': Pubsub should be loaded as a component, please see https://prosody.im/doc/modules/mod_pubsub
modulemanager: Unable to load module 'speakerstats': .../mod_speakerstats/mod_speakerstats.lua: No such file or directory
modulemanager: Unable to load module 'av_moderation': .../mod_av_moderation/mod_av_moderation.lua: No such file or directory
modulemanager: Unable to load module 'room_metadata': .../mod_room_metadata/mod_room_metadata.lua: No such file or directory
modulemanager: Unable to load module 'conference_duration_component': .../mod_conference_duration_component/...: No such file or directory
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604382
