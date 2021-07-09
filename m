From: "bhagwandassoni1953" <bhagwandassoni1953@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set GTKLookAndFeel in Java (Swing) applications
Date: Fri, 09 Jul 2021 09:22:41 +0000
Message-ID: <12472.c877046866@nixpkgs.nixlore.dev>
In-Reply-To: <12472@nixpkgs.nixlore.dev>
References: <12472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12472#issuecomment-877046866
X-GitHub-Login: bhagwandassoni1953
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

root@localhost:/LIST/Test1/DEMO25/jaydeepharmaceuticalssystem-code/JayDee/dist# java -jar JayDee.jar                                                              

Exception in thread "main" java.lang.Error: Cannot load com.sun.java.swing.plaf.gtk.GTKLookAndFeel                                                                        at java.desktop/javax.swing.UIManager.initializeDefaultLAF(UIManager.java:1406)                                                                                   at java.desktop/javax.swing.UIManager.initialize(UIManager.java:1517)            at java.desktop/javax.swing.UIManager.maybeInitialize(UIManager.java:1483)                                                                                        at java.desktop/javax.swing.UIManager.getInstalledLookAndFeels(UIManager.java:422)                                                                                at jaydee.Main.main(Main.java:53)
