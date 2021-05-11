From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam "browse local files" won't work
Date: Tue, 11 May 2021 23:01:18 +0000
Message-ID: <55128.c839261608@nixpkgs.nixlore.dev>
In-Reply-To: <55128@nixpkgs.nixlore.dev>
References: <55128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55128#issuecomment-839261608
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case (Pantheon desktop), i see this error in terminal:

```
/run/current-system/sw/bin/io.elementary.files: /steamrt/amd64/usr/lib/x86_64-linux-gnu/libjson-glib-1.0.so.0: no version information available (required by /nix/store/yv1pq8q93bamcrgddl35ps26n7kd0jzn-tracker-3.1.1/lib/libtracker-sparql-3.0.so.0)
/run/current-system/sw/bin/io.elementary.files: symbol lookup error: /nix/store/yv1pq8q93bamcrgddl35ps26n7kd0jzn-tracker-3.1.1/lib/libtracker-sparql-3.0.so.0: undefined symbol: json_generator_to_gstring, version libjson-glib-1.0.so.0
```

Linux 5.12.2, NixOS, 21.05.git.db0294aa60c (Okapi)
