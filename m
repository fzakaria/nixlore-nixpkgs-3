From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: Jitsi Meet
Date: Tue, 17 Mar 2020 20:15:58 +0000
Message-ID: <82805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82805
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

From the project website:

> Jitsi Meet - Secure, Simple and Scalable Video Conferences
>
> Jitsi Meet is an open-source (Apache) WebRTC JavaScript application that uses Jitsi Videobridge to provide high quality, secure and scalable video conferences. Jitsi Meet in action can be seen at here at the session #482 of the VoIP Users Conference.
>
> The Jitsi Meet client runs in your browser, without installing anything on your computer. You can try it out at https://meet.jit.si .
>
> Jitsi Meet allows very efficient collaboration. Users can stream their desktop or only some windows. It also supports shared document editing with Etherpad.

So this is a server side package. Clients can use just web browsers.

In addition to packaging Jitsi Meet, it'd be great to have a corresponding NixOS service definition, so it'd be easy to set up on a server.

Jitsi Meet requires Jitsi Videobridge (https://github.com/jitsi/jitsi-videobridge), so that would need packaging too.

**Metadata**

* homepage URL: https://jitsi.org/jitsi-meet/
* source URL: https://github.com/jitsi/jitsi-meet
* license: Apache 2
* platforms: linux at least

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82805
