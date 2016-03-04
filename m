From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roccat-tools: init at 3.9.0
Date: Fri, 04 Mar 2016 23:24:07 +0000
Message-ID: <13682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13682
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Created a new expression for roccat-tools

The software provides access to features found on roccat.org peripheral devices; such as mice and keyboards.
The software was tested using a ROCCAT® KONE PURE MILITARY wired usb mouse : http://roccat.org/en-GB/Products/Gaming-Mice/Kone-Pure-Series/Kone-Pure-Military/ and successfully changes the device's
settings.

roccat-tools allows the user to configure the following ROCCAT® products :
- ROCCAT® Arvo
- ROCCAT® Kone
- ROCCAT® Kone Pure Military
- ROCCAT® Kone XTD
- ROCCAT® Kone XTD Optical
- ROCCAT® Nyth
- ROCCAT® Ryos TKL
- ROCCAT® Ryos MK
- ROCCAT® Isku
- ROCCAT® Kone Plus
- ROCCAT® Kone Pure
- ROCCAT® Kone Pure Optical
- ROCCAT® Kova Plus
- ROCCAT® Pyra
- ROCCAT® Savu
- ROCCAT® Isku FX
- ROCCAT® Lua
- ROCCAT® Tyon
- ROCCAT® Kiro

The project http://sourceforge.net/projects/roccat/
is not supported by ROCCAT® but roccat did provide
the developer with peripherals in order to encourage
and ease his development of the software.

A roccat module also exists in the Linux® kernel
and was developed by the author of roccat-tools.

As a side note I will mention that the ROCCAT® device which
was tested is a very high quality product and I encourage
anyone who is in the market for a new mouse to consider
one due their positive attitude towards Linux® users
and sponsorship of e-sports.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13682
base-commit: b0f70e2ebb445a73f011ab6980a5abbd45d3410b
