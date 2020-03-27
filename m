From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 06:36:31 +0000
Message-ID: <82939.c604839624@nixpkgs.nixlore.dev>
In-Reply-To: <82939@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#issuecomment-604839624
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased on master to fix a merge conflict.

I ran nixpkgs review and got the following result:

```
2 package failed to build:
mediastreamer-openh264 trx

13 package built:
bctoolbox bcunit belcard belle-sip belr bzrtp liblinphone lime linphone mediastreamer msilbc ortp soci
```

I'll have a look later today or the weekend. My guess is those will be fixed once I just update them (or at least that mediastreamer-openh264 package).
