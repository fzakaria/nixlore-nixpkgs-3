From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus lacks (runtime) dependency on sgdisk
Date: Sat, 10 Dec 2016 22:19:54 +0000
Message-ID: <21054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21054
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If you right click on a device in nautilus and select "Format", fill inn the following form and press "go" (or whatever it's called), you'll be presented with an error message indicating that sgdisk is missing and the operation fails.

![image](https://cloud.githubusercontent.com/assets/133602/21076583/80e465d6-bf2f-11e6-84d3-b003441559dd.png)

As this the format operation clearly is a built-in functionality of nautilus, we should ensure that it works out of the box.

EDIT: added screenshot.

## Technical details

* System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21054
